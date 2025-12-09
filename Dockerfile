FROM --platform=linux/amd64 alpine:3.20

# Install Xorg, VNC server, fonts, window manager
RUN apk add --no-cache \
    xorg-server \
    openbox \
    ttf-dejavu \
    tigervnc \
    openjdk8 \
    stow \
    libc6-compat

# Create a dedicated user
RUN adduser -D VP4UML
ENV HOME=/home/VP4UML

COPY dotfiles $HOME/.dots
RUN mkdir -p /home/VP4UML/realworkspace
RUN chown -R VP4UML:VP4UML /home/VP4UML

USER VP4UML

RUN stow -d $HOME/.dots --target="$HOME" home
RUN echo "studenti" | vncpasswd -f > /home/VP4UML/.vnc/passwd && \
    chown -R VP4UML:VP4UML /home/VP4UML/.vnc && \
    chmod 600 /home/VP4UML/.vnc/passwd

ENV APP_COMMAND="$HOME/Visual_Paradigm_for_UML_11.0/bin/Visual_Paradigm_for_UML"
WORKDIR /home/VP4UML

# Entry point script
EXPOSE 5901
ENTRYPOINT [ "/bin/sh", "/home/VP4UML/start.sh" ]